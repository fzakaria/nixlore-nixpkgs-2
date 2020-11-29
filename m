From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipyard: init at 0.1.17
Date: Sun, 29 Nov 2020 05:12:43 +0000
Message-ID: <94561.c735344747@nixpkgs.nixlore.dev>
In-Reply-To: <94561@nixpkgs.nixlore.dev>
References: <94561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94561#issuecomment-735344747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disable the failing test:
```
panic: mkdir /homeless-shelter: permission denied [recovered]
    panic: mkdir /homeless-shelter: permission denied

goroutine 15 [running]:
testing.tRunner.func1.1(0x1b2f0c0, 0xc000133890)
    testing/testing.go:1072 +0x30d
testing.tRunner.func1(0xc000a6a780)
    testing/testing.go:1075 +0x41a
panic(0x1b2f0c0, 0xc000133890)
    runtime/panic.go:969 +0x1b9
github.com/shipyard-run/shipyard/pkg/utils.ShipyardTemp(0x52af11, 0xc00096f380)
    github.com/shipyard-run/shipyard/pkg/utils/utils.go:129 +0xe6
github.com/shipyard-run/shipyard/pkg/clients.TestContainerCreatesDirectoryForVolume(0xc000a6a780)
    github.com/shipyard-run/shipyard/pkg/clients/docker_tasks_container_create_test.go:293 +0x4c
testing.tRunner(0xc000a6a780, 0x1e14418)
    testing/testing.go:1123 +0xef
created by testing.(*T).Run
    testing/testing.go:1168 +0x2b3
FAIL    github.com/shipyard-run/shipyard/pkg/clients    0.047s
FAIL
```
