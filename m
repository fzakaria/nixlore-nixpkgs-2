From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME's systemd hardening conf make cert renewal fails for webroots outside of `/var/lib/acme`
Date: Fri, 24 Sep 2021 10:54:18 +0000
Message-ID: <139310.c926533950@nixpkgs.nixlore.dev>
In-Reply-To: <139310@nixpkgs.nixlore.dev>
References: <139310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139310#issuecomment-926533950
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think suggestion 2 is what I'd go for. #1 is not an ideal option as we
would rather keep the module as secure as possible. Adding all the unique
webroots not under /var/lib/acme should be pretty easy to automate.

On Fri 24 Sep 2021, 11:50 a.m. Ninjatrappeur, ***@***.***>
wrote:

> Describe the bug
>
> Since 7a10478
> <https://github.com/NixOS/nixpkgs/commit/7a10478ea7b992ffa1f19f389e53df0fe2aa936d>,
> all /var except /var/lib/acme gets mounted in a read-only fashion.
>
> This behaviour will break the existing acme deployments having a webroot
> set outside of /var/lib/acme.
>
> In my personal case, I have the webroot served by my main nginx. Meaning:
>
>   security.acme = {
>     email = "$redactedemail";
>     acceptTerms = true;
>     certs = {
>       "hardin.alternativebit.fr" = {
>         webroot = "/var/www/hardin.alternativebit.fr";
>         email = "$redactedemail";
>         group = "nginx";
>       };
>     };
>   };
>
> After 7a10478
> <https://github.com/NixOS/nixpkgs/commit/7a10478ea7b992ffa1f19f389e53df0fe2aa936d>,
> the cert renewal fails with:
>
> hardin systemd[1]: Starting Renew ACME certificate for hardin.alternativebit.fr...
> hardin acme-hardin.alternativebit.fr-start[756450]: + mkdir -p /var/www/hardin.alternativebit.fr/.well-known/acme-challenge
> hardin acme-hardin.alternativebit.fr-start[756450]: + chgrp nginx /var/www/hardin.alternativebit.fr/.well-known/acme-challe>
> hardin acme-hardin.alternativebit.fr-start[756452]: chgrp: changing group of '/var/www/hardin.alternativebit.fr/.well-known>
> hardin acme-hardin.alternativebit.fr-start[756453]: + echo 'Please ensure /var/www/hardin.alternativebit.fr/.well-known/acm>
> hardin acme-hardin.alternativebit.fr-start[756453]: Please ensure /var/www/hardin.alternativebit.fr/.well-known/acme-challe>
> hardin acme-hardin.alternativebit.fr-start[756453]: + exit 1
> hardin systemd[1]: acme-hardin.alternativebit.fr.service: Main process exited, code=exited, status=1/FAILURE
> hardin systemd[1]: acme-hardin.alternativebit.fr.service: Failed with result 'exit-code'.
> hardin systemd[1]: Failed to start Renew ACME certificate for hardin.alternativebit.fr.
>
> The fix I personally went with was to add my webroot to the readwritepath
> by overriding the service config.
>
>   systemd.services."acme-hardin.alternativebit.fr".serviceConfig = {
>     ReadWritePaths = [
>       "/var/www/hardin.alternativebit.fr"
>     ];
>   };
>
> That's however not a proper fix for NixPkgs. As it is, we'll silently
> break some already existing deployments. While that's something acceptable
> for nixos-unstable, I feel like we have to adopt a better migration path
> *before* the next stable release.
>
> I have three options in mind:
>
>    1. We could revert the ProtectSystem = "strict" hardening option to ProtectSystem
>    = "full";.
>    2. We could add the webroots to the ReadWritePaths config. Could this
>    backfire in some way?
>    3. We could trigger a assertion error warning the user that some of
>    their webroots are not in the ReadWritePaths and instruct them about
>    how to fix the issue.
>
> I did not manage do decide which of these solutions is the best. What do
> you think?
> Notify maintainers
>
> cc @m1cr0man <https://github.com/m1cr0man> @mweinelt
> <https://github.com/mweinelt> @NixOS/acme
> <https://github.com/orgs/NixOS/teams/acme>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/139310>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAXHIVX4B3HRILI6KV5NDBTUDRJXJANCNFSM5EVV3D2A>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>
