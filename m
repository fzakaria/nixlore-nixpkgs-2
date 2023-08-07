From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 07 Aug 2023 12:43:40 +0000
Message-ID: <241558.c1667788432@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-1667788432
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce your error on master. I also tried python 3.11, but that was blocked by tensorflow being marked broken on master. I'm disabling `test_in_interface` due to being flaky.

> Are you sure the package even works if there are so many test failures?

The gradio devs tend to move fast and break things, and the functionality they provide is incredibly simple but pimped with lots of fancy webdev. The gradio test suite is mostly integration testing with all the major ML frameworks, hence the ginormous check closure.

Perhaps the future is `doCheck = false`, but as of now i consider this testing coverage a major success 
![image](https://github.com/NixOS/nixpkgs/assets/140964/5743cc58-badc-47d5-9052-197dfb824c73)
