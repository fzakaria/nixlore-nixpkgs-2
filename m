From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Mar 2021 16:54:33 +0000
Message-ID: <112477.rc593318825@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc593275151@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc593275151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r593318825
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,152 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +    environment = {
> +      # RELEASE_TMP is used to write the state of the
> +      # VM configuration when the system is running
> +      # it needs to be a writable directory
> +      RELEASE_TMP = working_directory;
> +      # can be generated in an elixir console with
> +      # Base.encode32(:crypto.strong_rand_bytes(32))
> +      RELEASE_COOKIE = "my_cookie";

You're right the release cookie shouldn't be there.
I'll remove it and add a TODO to add the documentation regarding the release cookie later on
