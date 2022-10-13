From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Thu, 13 Oct 2022 21:44:08 +0000
Message-ID: <195126.c1278209897@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1278209897
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`MIT-SHM` issue for steam was solved by https://github.com/NixOS/nixpkgs/commit/721ea006a841176e6045b479e2d44ed2b47ed3d0 , we should probably do something similar or just make unsharing of PID namespace default to false as most use cases of `buildFHSUserEnv` for nixpkgs to make an application work, rather than try to isolate it using different kernel namespaces. "hardened" applications may choose to opt-in, but then we are getting to a discussion of usability vs security
