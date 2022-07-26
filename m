From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 26 Jul 2022 22:21:21 +0000
Message-ID: <165188.c1196038615@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1196038615
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I don't have much time lately.  I got a new job.

Basically I stopped because I hit the wall with what I know about how linking works.  The missing function I referred to before is defined in the main Xorg executable.  My understanding is that Xorg starts nvidia's shared library userspace xorg driver.  That shared lib sometimes will try to call functions defined in Xorg's binary.  In this case it is trying to call one that hasn't been loaded yet.  Hence why it calls out to ld.so to figure that out.  But this fails for a reason I don't understand.  It really should work.  I've verified that PopOS also does this same thing by stepping through gdb except the lookup succeeds.
