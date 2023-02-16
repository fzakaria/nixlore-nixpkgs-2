From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegraf: unable to run any inputs that `use_sudo = true`
Date: Thu, 16 Feb 2023 22:21:40 +0000
Message-ID: <216702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216702
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It is hard to configure `telegraf` to collect metrics like `inputs.smart` because while it allows you to configure the path to `smartctl` and `nvme`, both of those require `sudo` to run, and the only toggle for that is boolean. However, the way `telegraf` is built, `sudo` is not going to be in its path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set-up telegraf with

    ```
    [[inputs.smart]]
    use_sudo = true
    path_smart = "..."
    ```

   while also making sure that telegraf is able to run `sudo ${path_smart}` without a password.

2. Run telegraf, check logs for errors invoking smart due to missing `sudo`.

### Expected behavior

It should be easier to depend on plugins that require sudo.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216702
