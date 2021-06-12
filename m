From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Sat, 12 Jun 2021 10:57:10 +0000
Message-ID: <113661.c860037005@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-860037005
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have seen this idiom for switch several time:
> 
> ```
> {
>   defaultVersion = {
>       "8.13" = "1.5.0"   ;
>       "8.12" = "1.4.0"   ;
>       "8.11" = "1.3.2"   ;
>       "8.10" = "1.2.1"   ;
>       "8.9" = "1.1.0"    ;
>       "8.8" = "20190311" ;
>       "8.7" = if isLe "1.8" ssreflect.version then "1.0.0" else null;
>       "8.6" = "20171102" ;
>       "8.5" = "20170512" ;
>      }.${coq.coq-version} or null;
> }
> ```
> 
> it is both shorter and way easier to read than `switch`.

I used it in the begining, it works well for this particular example, but in the case of ranges of versions of two libs then it becomes unreadable.

And the question of maintainability matters, if you need to change completely the pattern at some point it becomes even harder for casual users...
