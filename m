From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsyncd: convert module to an INI generator
Date: Thu, 27 Jan 2022 21:35:21 +0000
Message-ID: <95335.c1023660131@nixpkgs.nixlore.dev>
In-Reply-To: <95335@nixpkgs.nixlore.dev>
References: <95335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95335#issuecomment-1023660131
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from Nadrieril's message of January 27, 2022 5:28 pm:
> FYI the ini generator is incorrect: rsyncd.conf expects to have the global settings first outside of any `[section]`, but this generates a `[global]` section instead. This means that settings like the port or user are not taken into account by the daemon.
> Given the way `formats.ini` works I don't think we can use it at all sadly.

Man page says yes, but that could be wrong. In the worst case scenario we can
`sed` the generated output.

```
GLOBAL PARAMETERS
       The first parameters in the file (before a  [module]  header)  are  the
       global  parameters.  Rsync also allows for the use of a "[global]" mod‐
       ule name to indicate the start of one or more global-parameter sections
       (the name must be lower case).
```
