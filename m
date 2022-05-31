From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.59.1 -> 1.60.0
Date: Tue, 31 May 2022 14:56:54 +0000
Message-ID: <175607.r990609150@nixpkgs.nixlore.dev>
In-Reply-To: <175607@nixpkgs.nixlore.dev>
References: <175607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175607#pullrequestreview-990609150
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Release notes:
> This release of Synapse adds a unique index to the state_group_edges table, in
order to prevent accidentally introducing duplicate information (for example,
because a database backup was restored multiple times). If your Synapse database
already has duplicate rows in this table, this could fail with an error and require manual remediation.

This does not seem to be addressed at all and will result in a non zero number of unexpected upgrade failures.
At least requires a warning in nixos release notes imho.
