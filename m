From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers die when executed with NO_NEW_PRIVS
Date: Sat, 26 Sep 2020 14:27:25 +0000
Message-ID: <98863.c699502494@nixpkgs.nixlore.dev>
In-Reply-To: <98863@nixpkgs.nixlore.dev>
References: <98863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98863#issuecomment-699502494
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, a better way of checking whether any escalation occurred (if not, we can simply exec the underlying binary without much care) is to check whether `AT_SECURE` is set in the auxiliary vector (see `getauxval(3)`).
