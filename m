From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-pages.service fails in test
Date: Sun, 01 Aug 2021 10:06:26 +0000
Message-ID: <132295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132295
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitlab-pages.service` fails to start in the gitlab nixos test since 5606e90f8741b67c863647613aae31021642e1c4

```
gitlab # [   37.643367] gitlab-pages[1325]: time="2021-08-01T10:01:13Z" level=info msg="GitLab Pages Daemon" revision=HEAD version=dev
gitlab # [   37.659111] gitlab-pages[1325]: time="2021-08-01T10:01:13Z" level=info msg="URL: https://gitlab.com/gitlab-org/gitlab-pages"
gitlab # [   37.692905] gitlab-pages[1325]: time="2021-08-01T10:01:13Z" level=fatal msg="could not create domains config source" error="GitLab API URL or API secret has not been provided"
gitlab # [   37.724232] systemd[1]: gitlab-pages.service: Main process exited, code=exited, status=1/FAILURE
gitlab # [   37.755868] systemd[1]: gitlab-pages.service: Failed with result 'exit-code'.
gitlab # [   37.835846] systemd[1]: gitlab-pages.service: Scheduled restart job, restart counter is at 1.
gitlab # [   37.850066] systemd[1]: Stopped GitLab static pages daemon.
gitlab # [   37.868927] systemd[1]: Started GitLab static pages daemon.
gitlab # [   38.192279] gitlab-pages[1340]: time="2021-08-01T10:01:13Z" level=info msg="GitLab Pages Daemon" revision=HEAD version=dev
gitlab # [   38.224292] gitlab-pages[1340]: time="2021-08-01T10:01:13Z" level=info msg="URL: https://gitlab.com/gitlab-org/gitlab-pages"
gitlab # [   38.260198] gitlab-pages[1340]: time="2021-08-01T10:01:13Z" level=fatal msg="could not create domains config source" error="GitLab API URL or API secret has not been provided"
gitlab # [   38.291559] systemd[1]: gitlab-pages.service: Main process exited, code=exited, status=1/FAILURE
gitlab # [   38.337716] systemd[1]: gitlab-pages.service: Failed with result 'exit-code'.
gitlab # [   38.375489] systemd[1]: gitlab-pages.service: Scheduled restart job, restart counter is at 2.
gitlab # [   38.396191] systemd[1]: Stopped GitLab static pages daemon.
[...]
```

In previous versions of gitlab-pages the same message was printed as a warning.

CC @marsam @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132295
