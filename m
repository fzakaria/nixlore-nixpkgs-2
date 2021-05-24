From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Mon, 24 May 2021 10:31:13 +0000
Message-ID: <123841.rc637848730@nixpkgs.nixlore.dev>
In-Reply-To: <123841.patch.b6570e723836@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev> <123841.patch.b6570e723836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r637848730
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-tls-ghostunnel.nix b/nixos/tests/podman-tls-ghostunnel.nix
> @@ -0,0 +1,150 @@
> [...]
> +    openssl req -subj '/CN=client' -new -key client-2-key.pem -out client-2.csr
> +    echo extendedKeyUsage = clientAuth > extfile-client.cnf
> +    openssl x509 -req -days 365 -sha256 -in client-2.csr -CA ca-2.pem -CAkey ca-2-key.pem -CAcreateserial -out client-2-cert.pem -extfile extfile-client.cnf
> +
> +    '';
> +  in
> +  {
> +    name = "podman";

```suggestion
    name = "podman-tls-ghostunnel";
```

Otherwise in the logs it looks like the `podman` test runs twice.
