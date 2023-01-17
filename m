From: "jmcdo29" <jmcdo29@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide GStreamer installation lacks access to basic plugins
Date: Tue, 17 Jan 2023 22:23:11 +0000
Message-ID: <187765.c1386163754@nixpkgs.nixlore.dev>
In-Reply-To: <187765@nixpkgs.nixlore.dev>
References: <187765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187765#issuecomment-1386163754
X-GitHub-Login: jmcdo29
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I had this working at one point, but it seems that installing obs-studio over the weekend caused something to clear out a variable, I guess. Any insights on moving forward would be great, right now `get-launch-1.0` can't find the `tee` element

```
GST_DEBUG=2 gst-launch-1.0 audiotestsrc ! audioconvert ! audioresample ! tee name=t t. ! queue ! pulsesink server=127.0.0.1 t. ! queue ! audio/x-raw,rate=44100,channels=2,format=S16LE ! udpsink host=localhost port=5555 -v 
0:00:00.012183268 66221       0xc91160 WARN     GST_ELEMENT_FACTORY gstelementfactory.c:701:gst_element_factory_make_with_properties: no such element factory "tee"!
0:00:00.012199637 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:851:priv_gst_parse_yyparse: no element "tee"
0:00:00.012208418 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:939:priv_gst_parse_yyparse: link has no sink [source=@0xe71510]
0:00:00.012214441 66221       0xc91160 WARN     GST_ELEMENT_FACTORY gstelementfactory.c:701:gst_element_factory_make_with_properties: no such element factory "queue"!
0:00:00.012218766 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:851:priv_gst_parse_yyparse: no element "queue"
0:00:00.012223739 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:939:priv_gst_parse_yyparse: link has no sink [source=t@(nil)]
0:00:00.014877098 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:939:priv_gst_parse_yyparse: link has no source [sink=@0xe7e450]
0:00:00.014892880 66221       0xc91160 WARN     GST_ELEMENT_FACTORY gstelementfactory.c:701:gst_element_factory_make_with_properties: no such element factory "queue"!
0:00:00.014901386 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:851:priv_gst_parse_yyparse: no element "queue"
0:00:00.014914855 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:939:priv_gst_parse_yyparse: link has no sink [source=t@(nil)]
0:00:00.016256677 66221       0xc91160 ERROR           GST_PIPELINE gst/parse/grammar.y:939:priv_gst_parse_yyparse: link has no source [sink=@0xe86290]
WARNING: erroneous pipeline: no element "tee"
```
```
gst-launch-1.0 --version                                              
gst-launch-1.0 version 1.20.3
GStreamer 1.20.3
Unknown package origin
```
```
{ pkgs, ... }:

{
	services.mopidy = let mopidyConfig = {
    serverHost = "127.0.0.1";
    ytAuthFile = "/etc/mopidy/auth.json";
    mpdPort = 6600;
    visualisationHost = "localhost";
    visualisationPort = 5555;
    withVisualisation = true;
  }; in with mopidyConfig; {
    enable = true;
    configuration = ''
      [core]
      restore_state=true
      [audio]
      output = ${if withVisualisation then
        "tee name=t ! queue ! pulsesink server=${serverHost} t. ! queue ! audio/x-raw,rate=44100,channels=2,format=S16LE ! udpsink host=${visualisationHost} port=${toString visualisationPort}"
      else 
        "autoaudiosink"
      }
      [ytmusic]
      enabled = true
      auth_json = ${ytAuthFile}
      [mpd]
      enabled = true
      hostname = ${serverHost}
      port = ${toString mpdPort}
    '';
    extensionPackages = with pkgs; [
      mopidy-ytmusic
      mopidy-mpd
      mopidy-iris
      mopidy-mpris
    ];
	};
	hardware.pulseaudio = {
    enable = true;
    tcp = {
      anonymousClients.allowedIpRanges = ["127.0.0.1"];
      enable = true;       
    };
	};
	nixpkgs.config.pulseaudio = true;
	environment.systemPackages = with pkgs; [
  	pulseaudio
  	gst_all_1.gstreamer
  	gst_all_1.gst-plugins-base
  	gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-libav
  	mopidy
  	mopidy-iris
  	mopidy-ytmusic
  	mopidy-mpd
  	mopidy-mpris
    (ncmpcpp.override {
      visualizerSupport = true;
      clockSupport = true;
    })
  ];
}
```
