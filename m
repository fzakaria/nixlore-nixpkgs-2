From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Mon, 20 Dec 2021 10:42:19 +0000
Message-ID: <146084.c997806300@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-997806300
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe if we force the version of QEMU to be consistent throughout these tests (Staying at version 6.0.0) it will be a better test. Since the test itself is relying on hardware behavior which has changed between QEMU 6.0.0 and QEMU 6.1.0.

So what version of QEMU *SHOULD* be used for this test? If 6.0.0 should be used, it's unable to be merged since it will never work on master (6.1.0). If 6.1.0 should be used, why it fails after bumping to 6.1.0?
Remind that 6.0.0 PASSED the test, 6.1.0 FAILED the test. If gvfs break somewhere else, it must be after QEMU bumping. Thus this test cannot test it out. We should at least fix the test to pass the commit of bumping QEMU. Then we can have another bisect to find out the gvfs issue.
