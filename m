From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Sun, 14 Feb 2021 05:08:53 +0000
Message-ID: <113031.c778726478@nixpkgs.nixlore.dev>
In-Reply-To: <113031@nixpkgs.nixlore.dev>
References: <113031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031#issuecomment-778726478
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default with this configuration
```
  services.mastodon = {
    enable = true;
    configureNginx = true;
    localDomain = "mastodon.my-site";
    smtp.user = "admin";
    smtp.fromAddress = "admin@mastodon.my-site";
    extraConfig = {
      DEFAULT_LOCALE = "ru";
    };
  };

  services.nginx = {
    enable = true;
    virtualHosts."mastodon.my-site" = {
      forceSSL = lib.mkForce true;
      enableACME = lib.mkForce false;
      sslCertificate    = "/var/lib/cert/default.crt";
      sslCertificateKey = "/var/lib/cert/default.key";
    };
  };
```
Sidekiq service throws an error:
```
фев 14 07:46:16 tech sidekiq[34487]: 2021-02-14T04:46:16.262Z pid=34487 tid=46qn WARN: ArgumentError: SMTP-AUTH requested but missing secret phrase
фев 14 07:46:16 tech sidekiq[34487]: 2021-02-14T04:46:16.262Z pid=34487 tid=46qn WARN: /nix/store/mv22lz78wxx92kaywmxdfmy0vzpgmbjw-ruby-2.7.2/lib/ruby/2.7.0/net/smtp.rb:780:in `check_auth_args'
```
Need change `services.mastodonauthenticate` to `false` or configure send e-mail with external smtp server.
With `services.mastodonauthenticate = true;` service postfix sending e-mail on behalf of the local hostname - on behalf of the local hostname - `helo=_local_hostname`. Need change to `helo=mastodon.my-site`. Otherwise, the spam filter may delete the email message.
```
фев 13 17:21:05 mail postfix/smtpd[20068]: connect from unknown[2600:...]
фев 13 17:21:05 mail postfix/smtpd[20068]: Anonymous TLS connection established from unknown[2600:...]: TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits) key-exchange ECDHE (P-384) server-signature ECDSA (P-256) server-digest SHA256
фев 13 17:21:06 mail policyd-spf[20115]: prepend Received-SPF: None (mailfrom) identity=mailfrom; client-ip=2600:...; helo=tech.localdomain; envelope-from=admin@mastodon.my-site; receiver=_my@e-mail
фев 13 17:21:06 mail postfix/smtpd[20068]: 4359E29: client=unknown[2600:70ff:b1c5:0:cfc9:30e9:ce1a:1555]
фев 13 17:21:06 mail postfix/cleanup[20117]: 4359E29: message-id=<6027e04d7a7d7_15a7e27da8486bb@tech.mail>
фев 13 17:21:07 mail postfix/cleanup[20117]: 4359E29: milter-reject: END-OF-MESSAGE from unknown[2600:...]: 4.7.1 Try again later; from=<admin@mastodon.my-site> to=<_my@e-mail> proto=ESMTP helo=<tech.localdomain>
```
Yes, I checked `TRUSTED_PROXY_IP`. Before checking, need to re-login your account, then the session IP address will be updated. Without `TRUSTED_PROXY_IP` my ip address is shows `127.0.0.1`.
