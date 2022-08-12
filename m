From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Fri, 12 Aug 2022 19:29:17 +0000
Message-ID: <173108.rc944777684@nixpkgs.nixlore.dev>
In-Reply-To: <173108.rc941262928@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev> <173108.rc941262928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#discussion_r944777684
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
> @@ -0,0 +1,76 @@
> [...]
> +            scale = 2;
> +          };
> +        };
> +      };
> +
> +      systemd.services.phosh = {
> +        environment = {
> +          # Accelerated graphics fail on phoc 0.20 (wlroots 0.15)

Yeah, I was testing with #183907 and without using the software renderer it failed saying "Could not find needed globals" with `outputs` being NULL:

```
phone # [  118.480569] systemd[838]: Starting Phosh, a shell for mobile phones...
phone # [  118.746481] .phosh-wrapped[4390]: Could not find needed globals
phone # outputs: 0, layer_shell: 0x118d100, idle_manager: 0x1196510, inhibit: 0x1196490, xdg_wm: 0x118d000, xdg_output: 0x118d080, wlr_output_manager: 0x1142400, wlr_foreign_toplevel_manager: 0x114f740[  118.816159] traps: .phosh-wrapped[4390] trap int3 ip:4a044f sp:7fffda8b42c0 error:0 in .phosh-wrapped[419000+c1000]
```
