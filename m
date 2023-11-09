From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-tools: adb: failed to check server version: protocol fault
Date: Thu, 09 Nov 2023 09:53:14 +0000
Message-ID: <253093.c1803505028@nixpkgs.nixlore.dev>
In-Reply-To: <253093@nixpkgs.nixlore.dev>
References: <253093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253093#issuecomment-1803505028
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik I had the same issue with non-nix adb when I tried to connect to ADB inside a docker image remotely.

What fixed the issue (IIRC) was running `adb server -a` rather than `adb start-server -a`. Could you stop ADB and then run `ADB_TRACE=all adb server -a` and then `ADB_TRACE=all adb devices`?
