From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kapacitor can't properly listen on 127.0.0.1
Date: Sun, 26 Jul 2020 18:48:02 +0000
Message-ID: <93934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93934
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The way kapacitor configuration works for a local influxdb installation, in combination with #57566 leads to problems:
 
* kapacitor is configured with the system hostname ([`config.networking.hostName`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/kapacitor.nix#L11)) that can't be overridden.
* The system hostname is entered into `/etc/hosts` with the entry `127.0.1.1  my-hostname`
* If you configure kapacitor to listen on a specific IP address, influxdb attempts to post subscriptions to kapacitor as `http://my-hostname:9092/...`, which attempts to post to `127.0.1.1`

=> kapacitor never receives data.

I haven't found a way to configure things such that it doesn't behave like this:

* setting a `kapacitor-hostname` on a hand-configured kapacitor extraConfig `[[influxdb]]` segment has no effect: influxdb still posts to `127.0.1.1`
* configuring kapacitor to listen on `127.0.1.1` weirdly enough causes influxdb to post back to `127.0.0.1`(!) of all places.

**To Reproduce**

Here's my configuration:

```nix
{ config, pkgs, ... }: {
  services.influxdb = {
    enable = true;
    extraConfig.http.bind-address = "127.0.0.1:8086";
    extraConfig.admin.http.bind-address = "127.0.0.1:8083";
  };

  services.kapacitor = {
    enable = true;
    bind = "127.0.0.1";
    defaultDatabase = {
      enable = true;
      url = "http://127.0.0.1:8086";
      username = "";
      password = "";
    };
  };
}
```

With this applied, `sudo journalctl -fu influxdb` shows the following errors (my hostname redacted):

```txt
Jul 26 14:41:31 monitor.home.boinkor.net influxd[29927]: ts=2020-07-26T18:41:31.531186Z lvl=info msg="Post \"http://my-hostname:9092/write?consistency=&db=telegraf&precision=ns&rp=autogen\": dial tcp 127.0.1.1:9092: connect: connection refused" log_id=0OF6hojl000 service=subscriber
```

**Expected behavior**

I would expect that configuring these services to listen on `127.0.0.1` leads to them talking over that interface exclusively; that a server's hostname isn't misconfigured like in `/etc/hosts` and that hostnames and IPs roundtrip.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@offlinehacker, @adamtulinius (as the reporter of #57566).

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.52, NixOS, 20.03post-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93934
