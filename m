From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Wed, 05 May 2021 08:32:05 +0000
Message-ID: <121728.c832513024@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832513024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why `chmod` was not executed: multiple commands need multiple `ExecStartPre`.


> The problem is not persistence, it's that the file `environmentFile` has to be readable by anywone because otherwise the dynamic user wouldn't be allowed to read it.

I was wrong there I think: It suffices if systemd can read that file.

Now, what is an issue though is that `tlsCert` and `tlsKey` have to be readable by the dynamic user, i.e. by everyone. I guess we need to copy these using root.
