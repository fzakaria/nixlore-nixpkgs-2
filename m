From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Easyeffects crashes when Echo Canceller is used
Date: Sun, 10 Sep 2023 22:19:23 +0000
Message-ID: <189481.c1712955684@nixpkgs.nixlore.dev>
In-Reply-To: <189481@nixpkgs.nixlore.dev>
References: <189481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189481#issuecomment-1712955684
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. The thing is, `easyeffects` used to work OK on my system. Then I tried the `pipewire` `echo-cancel` module, after which this issue appeared. However, now it's persisting. I undid the change, even tried booting into old generation, but `easyeffects` is still getting killed with the echo canceller on.

For reference, this is what I used to try to enable the echo cancel module (not sure if it ever worked):

```
  environemnt.etc."pipewire/pipewire.d/echo-cancel.conf".text =
    ''
      context.modules = [
        {
          name = libpipewire-module-echo-cancel
          args = {
            capture.props = {
              node.name = "Echo Cancellation Capture"
            }
            source.props = {
              node.name = "Echo Cancellation Source"
            }
            sink.props = {
              node.name = "Echo Cancellation Sink"
            }
            playback.props = {
              node.name = "Echo Cancellation Playback"
            }
          }
        }
      ]
    '';
```
