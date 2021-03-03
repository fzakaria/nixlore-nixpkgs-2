From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-occ: replace sudo with su
Date: Wed, 03 Mar 2021 13:31:43 +0000
Message-ID: <114966.c789715719@nixpkgs.nixlore.dev>
In-Reply-To: <114966@nixpkgs.nixlore.dev>
References: <114966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114966#issuecomment-789715719
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is in not using sudo to change user, but rather use su.

It does not run it as root, the actual things that should be executed, but rather you run the script as root, so it can do the 'su' part.

The difference is here, not to depend on sudo to change user, as it is not required and causes issues for people without sudo installed.

On 3 March 2021 13.05.52 CET, Aaron Andersen <notifications@github.com> wrote:
>> This script just needs to be run as root, and then it would work just fine.
>
>That statement doesn't sound true to me at all... but I haven't actually checked. It seems like there would be a ton of implications if you run this as another user than currently intended...
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/114966#issuecomment-789667114
