From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Tue, 07 Mar 2023 06:32:48 +0000
Message-ID: <219352.c1457619843@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1457619843
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `readStdout` may be indeed closer to conventional programming. But on the other hand, we need to think twice before introducing more methods and deprecating something...

Yes, exactly. If we add every use case to please everyone, the whole driver will become completely unmaintainable in a few years due to featuritis.
I'd prefer to not increase the number of methods and parameters on the test driver and have people build their own helpers on top of it. I think the goal of the test driver should be to provide the minimal set of methods that are as policy-free as possible to users who use their own helper functions to provide higher-level abstractions. We didn't have a good start here because the driver was already very rich in methods when I ported it from perl to python (couldn't just drop all that functionality in the existing >300 tests).

Looking at the functionality that @sir4ur0n is asking for, i have questions: Do you run another test framework in the integration test driver?
It seems like you tried to build this using the methods (`succeed` etc.) that are meant to represent test cases and not whole tests. 
It feels like you would want to create some kind of class that gets a process running in the background and connects the outputs to sockets/files/TCP streams and watches them. I would argue that that is functionality that can be on top of the driver, not inside the driver. Does this make sense?
I'd be always happy to help, maybe in some chat about design constraints.
