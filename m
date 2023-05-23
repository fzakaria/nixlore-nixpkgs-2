From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yor: init at 0.1.177
Date: Tue, 23 May 2023 12:47:48 +0000
Message-ID: <233612.c1559247109@nixpkgs.nixlore.dev>
In-Reply-To: <233612@nixpkgs.nixlore.dev>
References: <233612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233612#issuecomment-1559247109
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided to disable tests for now, failing on arm darwin:

```
yor> please make sure you have .so file in ../../../tests/yor_plugins/example. if not, run the following command:
yor> go build -gcflags="all=-N -l" -buildmode=plugin -o ../../../tests/yor_plugins/example/extra_tags.so ../../../tests/yor_plugins/example/*.go
yor> please make sure you have .so file in ../../../tests/yor_plugins/tag_group_example. if not, run the following command:
yor> go build -gcflags="all=-N -l" -buildmode=plugin -o ../../../tests/yor_plugins/tag_group_example/extra_tag_groups.so ../../../tests/yor_plugins/tag_group_example/*.go
yor> --- FAIL: Test_loadExternalTags (0.00s)
yor>     --- FAIL: Test_loadExternalTags/load_tags_plugins (0.00s)
yor>         runner_test.go:39:
yor>                    Error Trace:    runner_test.go:39
yor>                    Error:          Not equal:
yor>                                    expected: 2
yor>                                    actual  : 0
yor>                    Test:           Test_loadExternalTags/load_tags_plugins
yor>     --- FAIL: Test_loadExternalTags/load_tagGroups_plugins (0.00s)
yor>         runner_test.go:71:
yor>                    Error Trace:    runner_test.go:71
yor>                    Error:          Not equal:
yor>                                    expected: 1
yor>                                    actual  : 0
yor>                    Test:           Test_loadExternalTags/load_tagGroups_plugins
yor> panic: runtime error: index out of range [0] with length 0 [recovered]
yor>    panic: runtime error: index out of range [0] with length 0
yor> goroutine 8 [running]:
yor> testing.tRunner.func1.2({0x1064237c0, 0x140000565a0})
yor>    /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/testing/testing.go:1526 +0x1c8
yor> testing.tRunner.func1()
yor>    /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/testing/testing.go:1529 +0x384
yor> panic({0x1064237c0, 0x140000565a0})
yor>    /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/runtime/panic.go:884 +0x204
yor> github.com/bridgecrewio/yor/src/common/runner.Test_loadExternalTags.func2(0x140006031e0)
yor>    /private/tmp/nix-build-yor-0.1.177.drv-0/source/src/common/runner/runner_test.go:72 +0x494
yor> testing.tRunner(0x140006031e0, 0x1066ebca0)
yor>    /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/testing/testing.go:1576 +0x10c
yor> created by testing.(*T).Run
yor>    /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/testing/testing.go:1629 +0x368
yor> FAIL       github.com/bridgecrewio/yor/src/common/runner   0.435s
yor> FAIL
error: builder for '/nix/store/8n5l76xy77b92dil578mfbwyzcmq8dqf-yor-0.1.177.drv' failed with exit code 1;
       last 10 log lines:
       > panic({0x1064237c0, 0x140000565a0})
       >       /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/runtime/panic.go:884 +0x204
       > github.com/bridgecrewio/yor/src/common/runner.Test_loadExternalTags.func2(0x140006031e0)
       >       /private/tmp/nix-build-yor-0.1.177.drv-0/source/src/common/runner/runner_test.go:72 +0x494
       > testing.tRunner(0x140006031e0, 0x1066ebca0)
       >        /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/testing/testing.go:1576 +0x10c
       > created by testing.(*T).Run
       >         /nix/store/p8xaj4w8cjxc4js2pm56k2r3vcws92rq-go-1.20.3/share/go/src/testing/testing.go:1629 +0x368
       > FAIL github.com/bridgecrewio/yor/src/common/runner   0.435s
       > FAIL
```

and on hetzner amd:

```
yor> --- PASS: TestOutputCrasher (0.00s)
yor> === RUN   TestTagGroupCrasher
yor> --- PASS: TestTagGroupCrasher (0.00s)
yor> === RUN   TestListTagsGroupCrasher
yor> --- PASS: TestListTagsGroupCrasher (0.00s)
yor> PASS
yor> ok         github.com/bridgecrewio/yor/src/common/clioptions       0.013s
yor> === RUN   TestNewGitService
yor> === RUN   TestNewGitService/Get_correct_organization_and_repo_name
yor> 2023/05/23 12:43:40 Get "https://github.com/bridgecrewio/terragoat.git/info/refs?service=git-upload-pack": dial tcp: lookup github.com on [::1]:53: read udp [::1]:43916->[::1]:53: read: connection refused
yor> FAIL       github.com/bridgecrewio/yor/src/common/gitservice       0.015s
yor> FAIL
error: builder for '/nix/store/qrab1m6hi858l96mzimwvsrjqsjzh1yp-yor-0.1.177.drv' failed with exit code 1;
       last 10 log lines:
       > --- PASS: TestTagGroupCrasher (0.00s)
       > === RUN   TestListTagsGroupCrasher
       > --- PASS: TestListTagsGroupCrasher (0.00s)
       > PASS
       > ok    github.com/bridgecrewio/yor/src/common/clioptions       0.013s
       > === RUN   TestNewGitService
       > === RUN   TestNewGitService/Get_correct_organization_and_repo_name
       > 2023/05/23 12:43:40 Get "https://github.com/bridgecrewio/terragoat.git/info/refs?service=git-upload-pack": dial tcp: lookup github.com on [::1]:53: read udp [::1]:43916->[::1]:53: read: connection refused
       > FAIL     github.com/bridgecrewio/yor/src/common/gitservice       0.015s
       > FAIL
```

This latest looks like a firewall or networking issue, though I don't have access to firewall management, can't proceed further.

Other than that the binaries works flawlessly on arm and amd as well.
