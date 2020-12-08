From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 08 Dec 2020 16:21:18 +0000
Message-ID: <103225.c740732402@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-740732402
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm abusing this PR, but using the following configuration:
```nix
{
  hardware.pulseaudio.package = pkgs.pulseaudio-hsphfpd;
  hardware.pulseaudio.enable = true;
  hardware.bluetooth.hsphfpd.enable = true;
  hardware.bluetooth.enable = true;
}
```
 I can observe the following output
```Dec 08 17:12:24 guava hsphfpd.pl[18083]: Creating listening SCO socket
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Supported codecs combination on SCO socket by kernel:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Air codec CVSD with agent codec PCM_s16le_8kHz
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Air codec mSBC with agent codec mSBC
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Registered profile hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Registered profile hsp_hs
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Registered profile hsp_ag
Dec 08 17:12:24 guava hsphfpd.pl[18083]: added: profile_manager=/org/bluez
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Supported air codecs for adapter /org/bluez/hci0:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: ulaw
Dec 08 17:12:24 guava hsphfpd.pl[18083]: alaw
Dec 08 17:12:24 guava hsphfpd.pl[18083]: CVSD
Dec 08 17:12:24 guava hsphfpd.pl[18083]: AuriStream_2bit_8kHz
Dec 08 17:12:24 guava hsphfpd.pl[18083]: AuriStream_2bit_16kHz
Dec 08 17:12:24 guava hsphfpd.pl[18083]: AuriStream_4bit_8kHz
Dec 08 17:12:24 guava hsphfpd.pl[18083]: AuriStream_4bit_16kHz
Dec 08 17:12:24 guava hsphfpd.pl[18083]: mSBC
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Supported agent codecs for adapter /org/bluez/hci0:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: CVSD
Dec 08 17:12:24 guava hsphfpd.pl[18083]: mSBC
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Supported codecs combination for adapter /org/bluez/hci0 by kernel:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Air codec CVSD with agent codecs: PCM_s16le_8kHz
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Air codec mSBC with agent codecs: mSBC
Dec 08 17:12:24 guava hsphfpd.pl[18083]: added: adapter=/org/bluez/hci0 address=9C:B6:D0:D9:A8:F6
Dec 08 17:12:24 guava hsphfpd.pl[18083]: added: device=/org/bluez/hci0/dev_84_76_37_ED_D8_29 adapter=/org/bluez/hci0 endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf local_address=9C:B6:D0:D9:A8:F6 remote_address=84:76:37:ED:D8:29 profile=hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: New connection: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf profile=hfp_hf device=/org/bluez/hci0/dev_84_76_37_ED_D8_29 fd=6 version=1.7 features=59
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Opening connection for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Supported HF profile features:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: echo-canceling-and-noise-reduction
Dec 08 17:12:24 guava hsphfpd.pl[18083]: three-way-calling
Dec 08 17:12:24 guava hsphfpd.pl[18083]: voice-recognition
Dec 08 17:12:24 guava hsphfpd.pl[18083]: volume-control
Dec 08 17:12:24 guava hsphfpd.pl[18083]: wide-band-speech
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Creating uinput device for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf: FreeBuds 3 (HFP)
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+BRSF=763
Dec 08 17:12:24 guava hsphfpd.pl[18083]: HF features changed event
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Supported HF features:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: codec-negotiation
Dec 08 17:12:24 guava hsphfpd.pl[18083]: echo-canceling-and-noise-reduction
Dec 08 17:12:24 guava hsphfpd.pl[18083]: enhanced-call-control
Dec 08 17:12:24 guava hsphfpd.pl[18083]: enhanced-call-status
Dec 08 17:12:24 guava hsphfpd.pl[18083]: esco-s4-settings
Dec 08 17:12:24 guava hsphfpd.pl[18083]: three-way-calling
Dec 08 17:12:24 guava hsphfpd.pl[18083]: voice-recognition
Dec 08 17:12:24 guava hsphfpd.pl[18083]: volume-control
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: +BRSF: 16383
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+BAC=1,2
Dec 08 17:12:24 guava hsphfpd.pl[18083]: HF codecs changed event
Dec 08 17:12:24 guava hsphfpd.pl[18083]: HF codecs:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: CVSD
Dec 08 17:12:24 guava hsphfpd.pl[18083]: mSBC
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+CIND=?
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Request for list of supported AG indicators
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: +CIND: ("service",(0,1)),("call",(0,1)),("callsetup",(0-3)),("callheld",(0-2)),("signal",(0-5)),("roam",(0,1)),("battchg",(0-5)),("call_setup",(0-3)),("sounder",(0,1)),("message",(0,1)),("vox",(0,1)),("smsfull",(0,1))
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+CIND?
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Request for values of all AG indicators
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: +CIND: 0,0,0,0,0,0,0,0,0,0,0,0
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+CMER=3,0,0,1
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Request for activating reporting of AG indicators
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+CHLD=?
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Request for supported call hold and multiparty services
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: +CHLD: (0,1,1x,2,2x,3,4)
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+VGM=8
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+NREC=0
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Request for disabling of noise reduction and echo canceling
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: AT+XAPL=0A0B-A0B0-0100,1
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Apple features changed event
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Supported Apple features:
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:24 guava hsphfpd.pl[18083]: Line: +XAPL=iPhone,30
Dec 08 17:12:27 guava hsphfpd.pl[18083]: Trying to connect some telephony agent for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:27 guava hsphfpd.pl[18083]: There is no application with telephony agent for role client
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: AT+HUAWEIBATTERY=6,2,95,3,0,4,100,5,0,6,75,7,1
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Unknown command
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: ERROR
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: AT+IPHONEACCEV=1,1,9
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Apple indicators changed event
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Apple battery level changed
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: AT+TBSF=?
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Unknown command
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: ERROR
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: AT+HUAWEIBATTERY=?
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Unknown command
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: ERROR
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: AT+VGS=7
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Setting tx volume gain to 7
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:28 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:37 guava hsphfpd.pl[18083]: Disconnect connection: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf profile=hfp_hf device=/org/bluez/hci0/dev_84_76_37_ED_D8_29
Dec 08 17:12:37 guava hsphfpd.pl[18083]: Destroying uinput device for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:37 guava hsphfpd.pl[18083]: Closing connection for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: New connection: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf profile=hfp_hf device=/org/bluez/hci0/dev_84_76_37_ED_D8_29 fd=6 version=1.7 features=59
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Opening connection for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Supported HF profile features:
Dec 08 17:12:42 guava hsphfpd.pl[18083]: echo-canceling-and-noise-reduction
Dec 08 17:12:42 guava hsphfpd.pl[18083]: three-way-calling
Dec 08 17:12:42 guava hsphfpd.pl[18083]: voice-recognition
Dec 08 17:12:42 guava hsphfpd.pl[18083]: volume-control
Dec 08 17:12:42 guava hsphfpd.pl[18083]: wide-band-speech
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Creating uinput device for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf: FreeBuds 3 (HFP)
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+BRSF=763
Dec 08 17:12:42 guava hsphfpd.pl[18083]: HF features changed event
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Supported HF features:
Dec 08 17:12:42 guava hsphfpd.pl[18083]: codec-negotiation
Dec 08 17:12:42 guava hsphfpd.pl[18083]: echo-canceling-and-noise-reduction
Dec 08 17:12:42 guava hsphfpd.pl[18083]: enhanced-call-control
Dec 08 17:12:42 guava hsphfpd.pl[18083]: enhanced-call-status
Dec 08 17:12:42 guava hsphfpd.pl[18083]: esco-s4-settings
Dec 08 17:12:42 guava hsphfpd.pl[18083]: three-way-calling
Dec 08 17:12:42 guava hsphfpd.pl[18083]: voice-recognition
Dec 08 17:12:42 guava hsphfpd.pl[18083]: volume-control
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: +BRSF: 16383
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+BAC=1,2
Dec 08 17:12:42 guava hsphfpd.pl[18083]: HF codecs changed event
Dec 08 17:12:42 guava hsphfpd.pl[18083]: HF codecs:
Dec 08 17:12:42 guava hsphfpd.pl[18083]: CVSD
Dec 08 17:12:42 guava hsphfpd.pl[18083]: mSBC
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+CIND=?
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Request for list of supported AG indicators
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: +CIND: ("service",(0,1)),("call",(0,1)),("callsetup",(0-3)),("callheld",(0-2)),("signal",(0-5)),("roam",(0,1)),("battchg",(0-5)),("call_setup",(0-3)),("sounder",(0,1)),("message",(0,1)),("vox",(0,1)),("smsfull",(0,1))
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+CIND?
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Request for values of all AG indicators
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: +CIND: 0,0,0,0,0,0,0,0,0,0,0,0
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+CMER=3,0,0,1
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Request for activating reporting of AG indicators
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+CHLD=?
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Request for supported call hold and multiparty services
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: +CHLD: (0,1,1x,2,2x,3,4)
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+VGM=8
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+NREC=0
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Request for disabling of noise reduction and echo canceling
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: AT+XAPL=0A0B-A0B0-0100,1
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Apple features changed event
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Supported Apple features:
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:42 guava hsphfpd.pl[18083]: Line: +XAPL=iPhone,30
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Trying to connect some telephony agent for endpoint /org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: There is no application with telephony agent for role client
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: AT+IPHONEACCEV=1,1,9
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Apple indicators changed event
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Apple battery level changed
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: AT+TBSF=?
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Unknown command
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: ERROR
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: AT+HUAWEIBATTERY=?
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Unknown command
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: ERROR
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: AT+VGS=7
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:12:45 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:15:13 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:15:13 guava hsphfpd.pl[18083]: Line: AT+IPHONEACCEV=1,1,8
Dec 08 17:15:13 guava hsphfpd.pl[18083]: Apple indicators changed event
Dec 08 17:15:13 guava hsphfpd.pl[18083]: Apple battery level changed
Dec 08 17:15:13 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:15:13 guava hsphfpd.pl[18083]: Line: OK
Dec 08 17:16:08 guava hsphfpd.pl[18083]: Socket ready read: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:16:08 guava hsphfpd.pl[18083]: Line: AT+IPHONEACCEV=1,1,8
Dec 08 17:16:08 guava hsphfpd.pl[18083]: Apple indicators changed event
Dec 08 17:16:08 guava hsphfpd.pl[18083]: Apple battery level changed
Dec 08 17:16:08 guava hsphfpd.pl[18083]: Socket write: endpoint=/org/hsphfpd/hci0/dev_84_76_37_ED_D8_29/hfp_hf
Dec 08 17:16:08 guava hsphfpd.pl[18083]: Line: OK
```
But `pavucontrol` still says HSP/HFP unavailable.
