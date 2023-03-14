From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Tue, 14 Mar 2023 10:32:13 +0000
Message-ID: <221109.rc1135332906@nixpkgs.nixlore.dev>
In-Reply-To: <221109.r1338921475@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.r1338921475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1135332906
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-standard.nix b/nixos/lib/eval-config-standard.nix
> @@ -0,0 +1,68 @@
> [...]
> +                      `config._module.args` should be preferred when possible.
> +
> +    Return:
> +
> +      An attribute set containing `config.system.build.toplevel` among other
> +      attributes. See `lib.evalModules` in the Nixpkgs library.
> +
> +   */

This should be documented in the manual instead.
Comments are for implementation concerns, not for interfaces.
(Unless, we'd run the tooling that nixpkgs/lib uses. NixOS is more picky about tooling though, because it runs as part of each configuration by default. So I don't know if doing that is feasible. Let's keep it simple for this PR.)

```suggestion
  # See nixos/doc/.../....md
  # or https://nixos.org/manual/nixos/unstable/...
  # NOTE: We keep this interface simple, because almost everything can and should be done through `modules`!
```
