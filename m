From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 06:13:39 +0000
Message-ID: <137838.c919730514@nixpkgs.nixlore.dev>
In-Reply-To: <137838@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#issuecomment-919730514
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ironicclient, heatclient, and manilaclient can act as plugins to openstackclient. All you need to do is add them to openstackclient's propagatedBuildInputs. manilaclient may need to have its tests converted to passThru to avoid infinite recursion. The list of all openstackclient plugins can be found [here](https://docs.openstack.org/python-openstackclient/latest/contributor/plugins.html#plugins), although it seems to be incomplete.
