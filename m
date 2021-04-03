From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 03 Apr 2021 20:33:39 +0000
Message-ID: <102547.c812921783@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-812921783
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I got msbc working (the 16kHz mono codec for SCO connections, beyond the 8kHz cvsd). The option of msbc-support moved and in 0.3.24 it's in a different place than it was before. Most of the text is replicating the defaults; partial setting of options doesn't merge well I think. What I use:
```
  services.pipewire.enable = true;
  services.pipewire.pulse.enable = true;
  services.pipewire.media-session.config = {
    media-session = {
      "session.modules".default = [ "flatpak" "portal" "v4l2" "policy-node" "bluez5" ];
    };
    bluez-monitor.properties = {
      "bluez5.sbc-xq-support" = true;
      "bluez5.headset-roles" = [ "hfp_ag" ];
    };
    bluez-monitor.rules = [
      {
        matches = [ { "device.name" = "~bluez_card.*"; } ];
        actions = {
          "update-props" = {
             "bluez5.reconnect-profiles"  = [ "hfp_hf" "hsp_hs" "a2dp_sink" ];
             "bluez5.msbc-support" = true;
          };
        };
      }
      {
        matches = [
         { "node.name" = "~bluez_input.*"; }
         { "node.name" = "~bluez_output.*"; }
        ];
        actions = {
          "update-props" = {
             "node.pause-on-idle" = false;
          };
        };
      }
    ];
  };
```

After you set the profile to headset in pulseaudio:
```
$ pactl set-card-profile bluez_card.C9_50_76_E5_8D_58 headset-head-unit
```

you can check the codec used by:
```
$ pw-dump |grep bluez5.codec
        "api.bluez5.codec": "mSBC",
        "api.bluez5.codec": "mSBC",
```
