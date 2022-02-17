From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Thu, 17 Feb 2022 14:28:50 +0000
Message-ID: <160310.c1043008502@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1043008502
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you say these concerns are at least somewhat addressed by being clear both in options naming (`initial`) and in description (where we make it clear this happens only on initial setup)?

I strongly feel that the default MySQL configuration is unsafe and needs to be addressed somehow - options are here to allow users to opt out, but we need to provide sane defaults, especially for people who don't know much about MySQL. This does expose stateful shenanigans as options, but IMO here it's worth it. 

On February 17, 2022 6:29:40 AM GMT+03:00, Aaron Andersen ***@***.***> wrote:
>As someone who wants to remove the `ensureUsers` and `ensureDatabases` options *personally* these added options aren't something I think are a great idea... options like these can sometimes trick users into thinking that NixOS is doing something reproducible when in fact it is not.
>
>I'll clarify that I don't think these 2 new options will create something that isn't reproducible, but instead will contribute to people thinking `ensureUsers` and `ensureDatabases` like options are reproducible. But this is just my opinion... so take it or leave it.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1042537796
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
