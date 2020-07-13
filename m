From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: allow declarative bucket creation
Date: Mon, 13 Jul 2020 23:52:38 +0000
Message-ID: <89559.c657886966@nixpkgs.nixlore.dev>
In-Reply-To: <89559@nixpkgs.nixlore.dev>
References: <89559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89559#issuecomment-657886966
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a systemd service that starts after minio works for me:
```
systemd.services.minio-test = {
      enable = true;
      path = [ pkgs.minio];
      requiredBy = [ "multi-user.target" ]; 
      after = [ "network.target" "minio-access-key.service" "minio-secret-key.service" ];
      wants = [ "minio-access-key.service" "minio-secret-key.service" ];
      serviceConfig = {
        Type = "simple";
        User = "minio";      
      };
      script = ''
          export MINIO_ACCESS_KEY=$(cat /run/keys/minio-access-key) &&
          export MINIO_SECRET_KEY=$(cat /run/keys/minio-secret-key) &&
          minio server --address localhost:9000 --config-dir "/var/lib/minio/config" "/minio"
      '';
    };
    systemd.services.config-minio-test = {
      enable = true;
      path = [ pkgs.minio pkgs.minio-client];
      requiredBy = [ "multi-user.target" ]; 
      after = [ "minio-test.service" ];
      serviceConfig = {
        Type = "simple";
        User = "minio";      
      };
      script = ''
        export MINIO_ACCESS_KEY=$(cat /run/keys/minio-access-key) &&
        export MINIO_SECRET_KEY=$(cat /run/keys/minio-secret-key) &&
        mc config host add minio-test https://DOMAIN $MINIO_ACCESS_KEY $MINIO_SECRET_KEY --insecure && 
        mc admin user add minio-test $CLIENT_ACCESS_KEY $CLIENT_SECRET_KEY --insecure &&
        mc admin policy add minio-test POLICY /etc/s3-input-readonly-policy.conf --insecure &&
        mc admin policy set minio-test POLICY user=$CLIENT_ACCESS_KEY --insecure
      '';
    };
```
