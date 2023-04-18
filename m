From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 18 Apr 2023 17:32:30 +0000
Message-ID: <216230.rc1170366714@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1167969298@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1167969298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1170366714
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,145 @@
> [...]
> +                  source      = "${pkgs.writeText template config.content}"
> +                  ${optionalString (config.command != null)
> +                  "command     = \"${config.command}\""}
> +                  destination = "${config.destination}"
> +                  perms       = "${config.perms}"
> +                }
> +              '')
> +              templates);

You don't need `mkTemplates` :)

The following hcl config (slightly adapted from the `templates` option's example)
```hcl
template = {
  consul-cert = {
    destination = "/var/lib/consul/tls/cert.pem"
    command = "systemctl restart consul"
    content = <<EOL
{{ with secret "pki/issue/cert" "common_name=node.consul" "ttl=730h" }}
{{ .Data.certificate }}
{{ .Data.issuing_ca }}{{ end }}
EOL
  }
}
```
translates to the following json
```json
{
  "template": [
    {
      "consul-cert": [
        {
          "command": "systemctl restart consul",
          "content": "{{ with secret \"pki/issue/cert\" \"common_name=node.consul\" \"ttl=730h\" }}\n{{ .Data.certificate }}\n{{ .Data.issuing_ca }}{{ end }}\n",
          "destination": "/var/lib/consul/tls/cert.pem"
        }
      ]
    }
  ]
}
```
which can also be written as the following nix attribute set
```nix
{
  template = [
    {
      command = "systemctl restart consul";
      contents = ''
        {{ with secret "pki/issue/cert" "common_name=node.consul" "ttl=730h" }}
        {{ .Data.certificate }}
        {{ .Data.issuing_ca }}{{ end }}
      '';
      destination = "/var/lib/consul/tls/cert.pem";
    }
  ];
}
```
So I imagine something like
```nix
{
  services.vault-agent.instances.example.settings = {
    vault.address = "https://localhost:8200";
    template = [
      {
        command = "systemctl restart consul";
        contents = ''
          {{ with secret "pki/issue/cert" "common_name=node.consul" "ttl=730h" }}
          {{ .Data.certificate }}
          {{ .Data.issuing_ca }}{{ end }}
        '';
        destination = "/var/lib/consul/tls/cert.pem";
      }
    ];
  };
}
```---

You can reach me at https://matrix.to/#/@me:indeednotjames.com (or my mail on my github profile) if you want to work on this together or need some help without going through PR comments back and forth :)
Especially because I don't feel like I did a great job explaining it^^

---

https://www.hcl2json.com/ is pretty handy for this btw
