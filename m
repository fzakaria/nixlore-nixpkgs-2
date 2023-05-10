From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: add `package` Option
Date: Wed, 10 May 2023 19:21:03 +0000
Message-ID: <231096.rc1190309486@nixpkgs.nixlore.dev>
In-Reply-To: <231096.patch.8989ea27780e@nixpkgs.nixlore.dev>
References: <231096@nixpkgs.nixlore.dev> <231096.patch.8989ea27780e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231096#discussion_r1190309486
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -47,7 +54,7 @@ in
>              '';
>          in
>          {
> -          ExecStart = "${pkgs.vector}/bin/vector --config ${validateConfig conf}";
> +          ExecStart = "${cfg.package}/bin/vector --config ${validateConfig conf}";

```suggestion
          ExecStart = "${getExe cfg.package} --config ${validateConfig conf}";
```
