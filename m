From: "kapsh" <kapsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrain products cannot start -- "The IDE cannot execute a test script in the directory"
Date: Tue, 13 Dec 2022 15:00:37 +0000
Message-ID: <190316.c1348752279@nixpkgs.nixlore.dev>
In-Reply-To: <190316@nixpkgs.nixlore.dev>
References: <190316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190316#issuecomment-1348752279
X-GitHub-Login: kapsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simendsjo I had similar issue with another JB IDE on another distro, landed here from search anyway. The real issue were missing permissions on some files in JRE. 
If you are running IDE with jetbrains-runtime (bundled in jbr subdir or installed separately), check files `lib/{jcef_helper,jexec,jspawnhelper}` inside it, they should be executable.
