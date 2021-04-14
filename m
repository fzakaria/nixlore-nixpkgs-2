From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Wed, 14 Apr 2021 19:48:18 +0000
Message-ID: <119452.rc613541630@nixpkgs.nixlore.dev>
In-Reply-To: <119452.patch.3682a84e0668@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev> <119452.patch.3682a84e0668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#discussion_r613541630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -1,137 +1,134 @@
> [...]
> +        of build configuration work. rebar also provides dependency management,
> +        enabling application writers to easily re-use common libraries from a
> +        variety of locations (hex.pm, git, hg, and so on).
> +        '';
> +
> +      platforms = lib.platforms.unix;
> +      maintainers = lib.teams.beam.members;
> +      license = lib.licenses.asl20;

```suggestion
    meta = with lib; {
      homepage = "https://github.com/rebar/rebar3";
      description = "Erlang build tool that makes it easy to compile and test Erlang applications, port drivers and releases";
      longDescription = ''
        rebar is a self-contained Erlang script, so it's easy to distribute or
        even embed directly in a project. Where possible, rebar uses standard
        Erlang/OTP conventions for project structures, thus minimizing the amount
        of build configuration work. rebar also provides dependency management,
        enabling application writers to easily re-use common libraries from a
        variety of locations (hex.pm, git, hg, and so on).
        '';
      platforms = platforms.unix;
      maintainers = teams.beam.members;
      license = licenses.asl20;
```
