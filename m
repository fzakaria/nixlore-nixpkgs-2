From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: step-ca: access to keys
Date: Tue, 14 Dec 2021 14:37:14 +0000
Message-ID: <150719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150719
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For the service to start, you need to open access to files for all users.
Service `step-ca` is started as dynamic user `step`. In system, it is not possible to set access rights only to user `step`.

### Steps To Reproduce
```
sudo mkdir -p /var/data/step-ca/{certs,secrets}
nano /var/data/step-ca/secrets/password
step certificate create "Example CA" /var/data/step-ca/certs/root_ca.crt /var/data/step-ca/secrets/root_ca.key --profile root-ca --password-file=/var/data/step-ca/secrets/password --kty=EC --crv=P-521
step certificate create "Example  Intermediate CA" /var/data/step-ca/certs/intermediate_ca.crt /var/data/step-ca/secrets/intermediate_ca.key --profile intermediate-ca --password-file=/var/data/step-ca/secrets/password --ca-password-file=/var/data/step-ca/secrets/password --ca /var/data/step-ca/certs/root_ca.crt --ca-key /var/data/step-ca/secrets/root_ca.key
chmod 0644 /var/data/step-ca/certs/*.crt
chmod 0644 /var/data/step-ca/secrets/*.key
```

сс @mohe2015

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150719
