From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-image-renderer: init at 2020-12-01
Date: Fri, 01 Jan 2021 17:03:42 +0000
Message-ID: <108142.patch.a9d068247511@nixpkgs.nixlore.dev>
In-Reply-To: <108142@nixpkgs.nixlore.dev>
References: <108142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108142/commits/a9d068247511b58974a2b9910548fe1f4de341d3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package[1] is a replacement for the old phantomjs-integration[2]
which is practically EOL. It is basically used to render PNGs of panels
that triggered an alert in Grafana.

This package internally uses `puppeteer`[3] to control a headless
Chromium instance. Even though puppeteer recommends to use a fixed
revision of `chromium`, I checked that our default `pkgs.chromium` works
fine as well. Also, I don't think it's a good idea to use outdated
browser versions[4].

I used the latest revision from `master` on purpose since compiling the
code with `tsc` from `v2.0` didn't work and I couldn't figure out why.

[1] https://grafana.com/grafana/plugins/grafana-image-renderer
[2] https://grafana.com/blog/2020/05/07/grafana-7.0-preview-new-image-renderer-plugin-to-replace-phantomjs/
[3] https://github.com/puppeteer/puppeteer
[4] currently, puppeteer v2.0.0 is used which recommends revision 706915
    (v79.0.3945.130).
---
 .../grafana-image-renderer/default.nix        |   67 +
 .../grafana-image-renderer/package.json       |   69 +
 .../grafana-image-renderer/yarn.lock          | 3017 ++++++++++++++
 .../grafana-image-renderer/yarn.nix           | 3549 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 5 files changed, 6704 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana-image-renderer/default.nix
 create mode 100644 pkgs/servers/monitoring/grafana-image-renderer/package.json
 create mode 100644 pkgs/servers/monitoring/grafana-image-renderer/yarn.lock
 create mode 100644 pkgs/servers/monitoring/grafana-image-renderer/yarn.nix

[nixlore: this patch is 267322 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/grafana-image-renderer/default.nix b/pkgs/servers/monitoring/grafana-image-renderer/default.nix
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/package.json b/pkgs/servers/monitoring/grafana-image-renderer/package.json
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/yarn.lock b/pkgs/servers/monitoring/grafana-image-renderer/yarn.lock
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/yarn.nix b/pkgs/servers/monitoring/grafana-image-renderer/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a9d068247511b58974a2b9910548fe1f4de341d3.patch
