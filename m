From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Sat, 13 Mar 2021 18:19:09 +0000
Message-ID: <112322.c798734989@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-798734989
X-GitHub-Login: tashian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mohe2015, just a thought I had today about what else would make certificate management easier in NixOS. If this belongs on some other forum let me know, I'd love to join in the discussion.

I came across [this blog post from @Xe](https://christine.website/blog/prometheus-grafana-loki-nixos-2020-11-20) about setting up Grafana, Prometheus, loki, and node_exporter using NixOS. They mentioned doing TLS configuration using a custom CA. In their config it looks like they're pulling PEM files from an external HTTPS endpoint during setup.

It got me wondering what it would take to make ACME and shorter-lived certs possible on the service level in NixOS, with automated renewal. Does NixOS have an ACME client that could be composed with services like NGINX that don't have internal ACME support? I think it would be an excellent complement to the `step-ca` package.

For step-ca we have a [TLS cert renewal approach that uses systemd timers](https://smallstep.com/docs/step-ca/certificate-authority-server-production#renewal-using-systemd-timers), but the cert-renewer@ service almost always needs to be overridden to make renewal work for a given service. Certificate files have to be installed into a service-specific location, or the service has to be sent a HUP signal or restarted, etc. And if you want to add configuration for mutual TLS authentication (we ❤️ mTLS), things get a little more complex because now clients need certs too.

It would be amazing if there were some sort of NixOS cert management "sidecar" that just knew how do the right thing for a given service, and could be configured with an ACME CA.
