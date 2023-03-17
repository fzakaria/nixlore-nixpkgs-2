From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 01:51:52 +0000
Message-ID: <221109.rc1139554988@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1139475916@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1139475916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139554988
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -87,16 +83,23 @@ let
> [...]
> +  in {
>      config = {
>        _module.args = {
> -        inherit noUserModules baseModules extraModules modules;
> +        inherit extraModules;
> +        noUserModules = lib.mkOverride higherThanDefaultPriority noUserModules;
> +        baseModules = lib.mkOverride higherThanDefaultPriority baseModules;
> +        modules = lib.mkOverride higherThanDefaultPriority modules;

Perhaps a middle ground is

```
new entrypoint -> simple invocation -> call-nixos-impl.nix
old entrypoint -> more complete invocation -> call-nixos-impl.nix
```

... where we just have to make clear that `call-nixos-impl.nix` is a private interface for the purpose of not duplicating code.

This way we still have the option of removing the old entrypoint and the legacy bits, without incurring the significant cost of having two implementations of the same glue code.

Duplicated glue code is a very real problem. It may not seem bad for glue code to be duplicated as opposed to highly domain-logic-heavy code, but the outcomes are equally bad: stuff breaks when changes are made. Inconsistencies may trickle into the domain where they cause new problems that are then perpetuated because those can't be solved.

That was grim.

Ehm yeah, so I think a shared implementation is really important for the foreseeable future where we do need to maintain both the new and old interfaces.
