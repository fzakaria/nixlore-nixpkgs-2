From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Mon, 13 Jun 2022 08:42:44 +0000
Message-ID: <173452.rc895470520@nixpkgs.nixlore.dev>
In-Reply-To: <173452.patch.f7105ec3e3a9@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev> <173452.patch.f7105ec3e3a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#discussion_r895470520
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/nbb/deps.edn b/pkgs/development/interpreters/clojure/nbb/deps.edn
> @@ -0,0 +1,15 @@
> +
> +{
> + :deps {
> +        com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}

If clojure CLI is invoked (I supposed the `bb release` command is invoking it), clojure will make a network request to resolve the tag. To avoid that, remove `:git/tag` and use the full sha
