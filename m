From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: filter-out .git
Date: Thu, 12 Nov 2020 09:11:27 +0000
Message-ID: <94960.c725947486@nixpkgs.nixlore.dev>
In-Reply-To: <94960@nixpkgs.nixlore.dev>
References: <94960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94960#issuecomment-725947486
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you know, but the nix-gitignore in siers/nix-gitignore has the
`.git` pattern added and it seems to be working judging by no issues filed
about this.

On Thu, Nov 12, 2020 at 11:07 AM Raitis Veinbahs <veinbahs@gmail.com> wrote:

> How did you test it?
>
> On Wed, Nov 11, 2020 at 10:06 PM symphorien <notifications@github.com>
> wrote:
>
>> *@symphorien* commented on this pull request.
>> ------------------------------
>>
>> In pkgs/build-support/nix-gitignore/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/94960#discussion_r521608315>:
>>
>> > @@ -148,10 +148,10 @@ in rec {
>>        '');
>>
>>    withGitignoreFile = patterns: root:
>> -    lib.toList patterns ++ [(root + "/.gitignore")];
>> +    lib.toList patterns ++ [ ".git" ] ++ [(root + "/.gitignore")];
>>
>> I undid this after testing:
>>
>> error: reading from file: Is a directory
>>
>> because ".git" is a gitignore patter, not a path to a file to be read.
>>
>> —
>> You are receiving this because you were mentioned.
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/94960#discussion_r521608315>, or
>> unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AABZNC3RRJFUEGPFNN4QJATSPLVEVANCNFSM4PYZRTEA>
>> .
>>
>
>
> --
> Raitis Veinbahs, +371 2236 4708
>

--
Raitis Veinbahs, +371 2236 4708
