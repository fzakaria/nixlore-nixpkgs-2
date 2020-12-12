From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka: remove old versions
Date: Sat, 12 Dec 2020 18:06:25 +0000
Message-ID: <105781.c743793665@nixpkgs.nixlore.dev>
In-Reply-To: <105781@nixpkgs.nixlore.dev>
References: <105781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105781#issuecomment-743793665
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am strongly against aliasing the old versions. I do think aliasing would make it very easy to shoot oneself in the foot. Let's say someone updates to a newer NixOS version but doesn't read the release notes too carefully. If he deploys the new version, this will silently upgrade Kafka and very likely cause downtime to the Kafka cluster. As Kafka is often used as highly-available message broker and as essential part of distributed systems, this needs to be avoided at all costs.

I see two feasible options:

1. Remove the old versions without aliases.

2. Keep the old versions.

If we go with 2, we probably should mark all old versions as insecure as I highly doubt that Apache provides security updates for e.g. version 0.9 (released 2015).

I think there is also precedent for having to manually update the package name, specifically postgresql. They are also somewhat similar as both Postgresql and Kafka usually require manual steps when performing upgrades between major versions and that they both often are critical services.
