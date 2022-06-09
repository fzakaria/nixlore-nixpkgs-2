From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: patch curl netrc regression
Date: Thu, 09 Jun 2022 15:17:04 +0000
Message-ID: <176974.rc893637984@nixpkgs.nixlore.dev>
In-Reply-To: <176974.rc893563663@nixpkgs.nixlore.dev>
References: <176974@nixpkgs.nixlore.dev> <176974.rc893563663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176974#discussion_r893637984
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

I've misread it, but let's be safe and check the pointer before checking for a blank string.
```suggestion
+    if(userp && !*userp && passwdp && *passwdp) {
```

ie make the blank check null-pointer safe.

Honestly C code with this much pointers makes me very anxious. I have a lot of respect for people who can program in such an environment.
