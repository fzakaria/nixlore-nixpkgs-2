From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Thu, 11 Jul 2024 09:33:21 +0000
Message-ID: <199024.c2222469190@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2222469190
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly it's unlikely, I've talked to one of the NVidia developers and we've confirmed it's our problem not theirs. It seems like the nvidia driver mamages to get dybamically linked with a library which it should not be linked with, then proceeds to somehow call into it and segfaults. They've confirmed it should *never* call that lib. I'll look at the conversation later and update with more detail.
