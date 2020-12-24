From: "h0m1" <h0m1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module services.prometheus.exporters.nginx is broken
Date: Thu, 24 Dec 2020 16:31:33 +0000
Message-ID: <107541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107541
X-GitHub-Login: h0m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you try to change the port of the nginx-exporter module it does not work. The exporter always uses the default port 9113.

It seems the arguments for nginx.ssl-verify are passed incorrectly. Thats a bool-argument (in golang). For boolean arguments it is not allowed to use a space between the parameter-name and the value. You can use an equal sign like "--nginx.ssl-verify=1" to make it work.

In the end everything after "--nginx.ssl-verify 1" is not parsed correctly. The default values are used.

Another problem is that "--prometheus.const-labels" expects arguments (the last argument). But when the constLabels-Option from the module is empty (the default value), there are no arguments. Then the application does not start at all.

**To Reproduce**
Steps to reproduce the behavior:
1. activate the prometheus.exporters.nginx-module
2. set the port option to something other than 9113
3. check the output of "systemctl status prometheus-nginx-exporter.service"

/nix/store/pgil3qyp1z5ncak9kg7mbqq4vy773add-nginx_exporter-0.6.0/bin/nginx-prometheus-exporter --nginx.scrape-uri http://localhost/nginx_status --nginx.ssl-verify 1 --web.listen-address 127.0.0.1:9004 --web.telemetry-path /metrics --prometheus.const-labels

=> 2020/12/24 16:58:03 Listening on :9113

**Expected behavior**
pass the configured port correctly

**Notify maintainers**
@WilliButz 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.84, NixOS, 20.09.2344.a3a3dda3bac (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2344.a3a3dda3bac"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107541
