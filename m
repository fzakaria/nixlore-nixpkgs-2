From: "droidmonkey" <droidmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Sat, 23 Apr 2022 14:42:03 +0000
Message-ID: <166010.c1107514165@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1107514165
X-GitHub-Login: droidmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error likely is happening here: https://github.com/keepassxreboot/keepassxc/blob/f15ee904298d62ef5bda0cd8eda9ace45d7288ff/src/autotype/AutoType.cpp#L338

We missed a guard to make sure a main window was present before trying to show an error message box. Although... why there is an error displaying for this test is another matter entirely. This would basically point to the auto-type plugin failing to work at all.
