From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 04 Mar 2021 05:58:24 +0000
Message-ID: <112477.rc587165549@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r587165549
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,144 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +Setup will require the following steps
> +
> +- Keep in mind that having secrets in the build time environment variables is not recommended. If those are not secrets they can be directly included in the config.
> +- move your secrets to runtime envionment variables. For more information about this check [runtime.exs docs](https://hexdocs.pm/mix/Mix.Tasks.Release.html#module-runtime-configuration). On a fresh Phoenix build that would mean that both of the `DATABASE_URL` and `SECRET_KEY` need be moved to `runtime.exs`.
> +- `cd assets` and `node2nix --development` will generate a nix expression containing your frontend dependencies
> +- commit and push those changes
> +- you can now `nix-build .`
> +- When you need to run the release, you will need to at least supply the environment variable RELEASE_TMP that you have write access to.

```suggestion
- When you need to run the release, you will need to at least supply the environment variable `RELEASE_TMP` that you have write access to.
```
