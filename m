From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 1.0.0 -> 1.0.1
Date: Wed, 27 Oct 2021 20:53:46 +0000
Message-ID: <143121.c953302563@nixpkgs.nixlore.dev>
In-Reply-To: <143121@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121#issuecomment-953302563
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I'll try to move it to the module.
Btw. thank you very much for the support (this PR is becoming a bit like a
workshop, but nevertheless appreciate the knowledgesharing).

On Wed, Oct 27, 2021 at 10:44 PM Sandro ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/servers/web-apps/searx/default.nix
> <https://github.com/NixOS/nixpkgs/pull/143121#discussion_r737832721>:
>
> > @@ -59,6 +59,8 @@ toPythonModule (buildPythonApplication rec {
>    pythonImportsCheck = [ "searx" ];
>
>    postInstall = ''
> +    # change default password (otherwise it wont run)
> +    sed -i 's/ultrasecretkey/'$RANDOM'/g' $out/lib/python*/site-packages/searx/settings.yml
>
> This should be done in the module to make the package reproducible.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/143121#discussion_r737832721>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABL6ZEVAZ3JVWZA4XS3ULTUJBXEPANCNFSM5G2ABHAQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>

--
L Ξ Ο N   V Λ N   Κ Λ Μ Μ Ξ N

Senior creative technologist & researcher
https://2wa.isvery.ninja/hello
https://www.linkedin.com/in/leonvankammen
