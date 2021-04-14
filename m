From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when evaluating NetBSD
Date: Wed, 14 Apr 2021 14:47:23 +0000
Message-ID: <119323.c819576234@nixpkgs.nixlore.dev>
In-Reply-To: <119323@nixpkgs.nixlore.dev>
References: <119323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119323#issuecomment-819576234
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native evaluation is not an issue, turns out the issue was just that depending on the evaluation of `stdenv.cc` tripped up the evaluation of the cross stdenv for `amd64-netbsd`: #119430.
