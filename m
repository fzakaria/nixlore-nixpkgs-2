From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] Misc static improvements (mainly ocaml and a regression linked to b0b5ef7286dca098f40f5075175105c3c0dfbe05)
Date: Thu, 12 Aug 2021 10:03:40 +0000
Message-ID: <133008.c897509725@nixpkgs.nixlore.dev>
In-Reply-To: <133008@nixpkgs.nixlore.dev>
References: <133008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133008#issuecomment-897509725
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with 1. but I have no idea how to implement that... would you have a hint?

12 août 2021 04:10:13 John Ericson ***@***.***>:

> I like where are you are going with this :). Two things, and then it's good
> 
1. > You should fix *dontAddStaticConfigureFlags* by instead making the stdenv adapter also override the definition *overrideAttrs*. The problem is *overrideAttrs* closes over the old *mkDerivation*. I don't like seeing new stuff in *setup.sh* because that file has a terrible history of only growing more complex, never shrinking.
> 
2. > *ocamlFixPackage* *ocamlStaticAdapter* barely do anything now, can you just kill them off entirely? I want to get rid of the stdenv adapter completely and you've already done the hard underlying work of getting us closer :).
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/133008#issuecomment-897291814], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ADADGA2SUHLOQKJF3VFI4P3T4MUQDANCNFSM5BXKRS5A].
> Triage notifications on the go with GitHub Mobile for iOS[https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675] or Android[https://play.google.com/store/apps/details?id=com.github.android&utm_campaign=notification-email]. [data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAD8AAAA/CAYAAABXXxDfAAAAAXNSR0IArs4c6QAAAARzQklUCAgICHwIZIgAAAAmSURBVGiB7cEBDQAAAMKg909tDwcUAAAAAAAAAAAAAAAAAAAAJwY+QwABivJx1AAAAABJRU5ErkJggg==###24x24:true###][Image de pistage][https://github.com/notifications/beacon/ADADGAYIOZGK2RRTSBQEF7TT4MUQDA5CNFSM5BXKRS5KYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOGV5ZMJQ.gif]
>
