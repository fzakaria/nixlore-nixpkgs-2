From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: enable tests
Date: Mon, 25 Jan 2021 20:00:12 +0000
Message-ID: <110485.c767076658@nixpkgs.nixlore.dev>
In-Reply-To: <110485@nixpkgs.nixlore.dev>
References: <110485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110485#issuecomment-767076658
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gh` build error occurs after this update:
```
ok      github.com/cli/cli/pkg/cmd/issue/shared 0.053s
ok      github.com/cli/cli/pkg/cmd/issue/status 0.042s
--- FAIL: TestIssueView_tty_Preview (0.00s)
    --- FAIL: TestIssueView_tty_Preview/Open_issue_without_metadata (0.00s)
        view_test.go:263: output did not match regexp /Open.*marseilles opened about 9 years ago.*9 comments/
            > output
            ix of coins
            Open • marseilles opened about 10 years ago • 9 comments


              **bold story**


            ———————— Not showing 9 comments ————————


            Use --comments to view the full conversation
            View this issue on GitHub: https://github.com/OWNER/REPO/issues/123

    --- FAIL: TestIssueView_tty_Preview/Open_issue_with_metadata (0.00s)
        view_test.go:263: output did not match regexp /Open.*marseilles opened about 9 years ago.*9 comments/
            > output
            ix of coins
            Open • marseilles opened about 10 years ago • 9 comments
            8 😕 • 7 👀 • 6 ❤️ • 5 🎉 • 4 😄 • 3 🚀 • 2 👎 • 1 👍
            Assignees: marseilles, monaco
            Labels: one, two, three, four, five
            Projects: Project 1 (column A), Project 2 (column B), Project 3 (column C), Project 4 (Awaiting triage)
            Milestone: uluru


              **bold story**


            ———————— Not showing 9 comments ————————


            Use --comments to view the full conversation
            View this issue on GitHub: https://github.com/OWNER/REPO/issues/123

    --- FAIL: TestIssueView_tty_Preview/Open_issue_with_empty_body (0.00s)
        view_test.go:263: output did not match regexp /Open.*marseilles opened about 9 years ago.*9 comments/
            > output
            ix of coins
            Open • marseilles opened about 10 years ago • 9 comments
            Labels: tarot


              No description provided


            ———————— Not showing 9 comments ————————


            Use --comments to view the full conversation
            View this issue on GitHub: https://github.com/OWNER/REPO/issues/123

    --- FAIL: TestIssueView_tty_Preview/Closed_issue (0.00s)
        view_test.go:263: output did not match regexp /Closed.*marseilles opened about 9 years ago.*9 comments/
            > output
            ix of coins
            Closed • marseilles opened about 10 years ago • 9 comments
            Labels: tarot


              **bold story**


            ———————— Not showing 9 comments ————————


            Use --comments to view the full conversation
            View this issue on GitHub: https://github.com/OWNER/REPO/issues/123

FAIL
FAIL    github.com/cli/cli/pkg/cmd/issue/view   0.058s
?       github.com/cli/cli/pkg/cmd/pr   [no test files]
ok      github.com/cli/cli/pkg/cmd/pr/checkout  0.076s
ok      github.com/cli/cli/pkg/cmd/pr/checks    0.058s

```
Building with `nix.useSandbox = true;`
