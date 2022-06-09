From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: patch curl netrc regression
Date: Thu, 09 Jun 2022 14:52:19 +0000
Message-ID: <176974.rc893607523@nixpkgs.nixlore.dev>
In-Reply-To: <176974.rc893563663@nixpkgs.nixlore.dev>
References: <176974@nixpkgs.nixlore.dev> <176974.rc893563663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176974#discussion_r893607523
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/netrc-regression.patch b/pkgs/tools/networking/curl/netrc-regression.patch
> @@ -0,0 +1,16 @@
> [...]
> +--- a/lib/url.c
> ++++ b/lib/url.c
> +@@ -2971,6 +2971,12 @@ static CURLcode override_login(struct Curl_easy *data,
> +       /* don't update the user name below */
> +       userp = NULL;
> +     }
> ++    /* no user was set but a password, set a blank user */
> ++    if(userp && !*userp && *passwdp) {

It comes with a test suite, but it doesn't seem to have caught this bug. And yes, we run the tests.

About the empty password case, do you have a suggestion how to handle it better?
