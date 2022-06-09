From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: patch curl netrc regression
Date: Thu, 09 Jun 2022 14:17:35 +0000
Message-ID: <176974.rc893563663@nixpkgs.nixlore.dev>
In-Reply-To: <176974.patch.85f2a13ee374@nixpkgs.nixlore.dev>
References: <176974@nixpkgs.nixlore.dev> <176974.patch.85f2a13ee374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176974#discussion_r893563663
X-GitHub-Login: roberth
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

If I read this correctly, a blank user will also be set if the password is blank. That's not necessary for cachix and it's slightly risky.
Does curl come with a test that exercises the usual user+pass both set combination, to make sure we don't accidentally clear the user? And do we run it?
