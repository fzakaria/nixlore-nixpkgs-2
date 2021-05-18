From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.nsd.keys` is broken
Date: Tue, 18 May 2021 23:11:56 +0000
Message-ID: <118140.c843626240@nixpkgs.nixlore.dev>
In-Reply-To: <118140@nixpkgs.nixlore.dev>
References: <118140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118140#issuecomment-843626240
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka I took a stab at this, please take a look.
We don't get around modifying nsd.conf in any case, so I opted to inject fake keys temporarily (just dropping the keys didn't work, because then `nsd-checkconf` complained at their references).
This still retains the usefulness of checkconf during buildtime - at least partially because the build can't check the to-be-included keys, obviously.
The only other option that I'm seeing right now is to skip checkconf alltogether.
