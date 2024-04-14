From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Sun, 14 Apr 2024 00:34:15 +0000
Message-ID: <230623.c2053820777@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2053820777
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious on opinions of how to approach translating declared options into the `ossec.conf` file. ClamAV is a simplistic key value pair while Wazuh utilizes XML [[1]](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/index.html).

Aside from copying and generating the entire sample `ossec.conf` within the nix expression, I'm attempting to explore other ways to go about this. I'm aware there's a [`toXML` built-in](https://noogle.dev/f/builtins/toXML), but the output is way verbose, I don't think it would work. I'm not sure if it would be worth overengineering that process using something like the `json2xml` Python tool. Another path to take would just be `sed` and replacing the default entries (required/essentials for the agent to function and register). Thoughts?

Sample, default `ossec.conf` agent config: https://github.com/wazuh/wazuh/blob/master/etc/ossec-agent.conf
