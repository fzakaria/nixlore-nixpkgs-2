From: "nberlee" <nberlee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: pam_mkhomedir umask to 0077
Date: Fri, 17 Sep 2021 06:04:25 +0000
Message-ID: <133006.c921523598@nixpkgs.nixlore.dev>
In-Reply-To: <133006@nixpkgs.nixlore.dev>
References: <133006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133006#issuecomment-921523598
X-GitHub-Login: nberlee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the urgency is not clear; this is a security issue:
pam_mkhomedir creates home directories which are world readable (755). This is unexpected because normal (users.users.*/adduser/useradd) behavior is to create home directories with 700.

The umask set here does not relate to the umask of the newly created user when logged in.

Please tell me what to do to get this merged.
