From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: fix build on darwin
Date: Sat, 20 Nov 2021 03:53:31 +0000
Message-ID: <146715.c974587812@nixpkgs.nixlore.dev>
In-Reply-To: <146715@nixpkgs.nixlore.dev>
References: <146715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146715#issuecomment-974587812
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine. The problem doesn’t appear to be related to Airflow itself. The test is enumerating processes and checking the command-lines for the one it wants to kill as part of the test. From what I can tell, the method psutil uses doesn’t always work. According to the [XNU source][1], access to the command-line arguments of other processes is restricted unless you have an entitlement.

I ran the snippet in a terminal and got the same `AccessDenied` when it tried to get the command-line arguments of `launchd`. That matches the error in the `nix log` (pid 1 is `launchd`).

[1]: https://github.com/apple/darwin-xnu/blob/2ff845c2e033bd0ff64b5b6aa6063a1f8f65aa32/bsd/kern/kern_sysctl.c#L1315
