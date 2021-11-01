From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Mon, 01 Nov 2021 22:00:31 +0000
Message-ID: <133495.c956701589@nixpkgs.nixlore.dev>
In-Reply-To: <133495@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#issuecomment-956701589
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks intentional. From the bash-5.1-beta [changelog](https://git.savannah.gnu.org/cgit/bash.git/tree/CHANGES?h=bash-5.1#n95):

> 1. Changes to Bash
>    …
>    g. Avoid performing tilde expansion after `:' in words that look like assignment statements when in posix mode.

Although, hmm, that seems to contradict POSIX, which [says](https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_06_01):

> In an assignment (see XBD [*Variable Assignment*](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap04.html#tag_04_23)), multiple tilde-prefixes can be used: at the beginning of the word (that is, following the \<equals-sign\> of the assignment), following any unquoted \<colon\>, or both.
