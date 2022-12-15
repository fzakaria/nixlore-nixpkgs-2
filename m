From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flyway needs to respect `JAVA_ARGS` in order to connect to the database over TLS/SSL
Date: Thu, 15 Dec 2022 07:37:25 +0000
Message-ID: <206201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206201
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `flyway` package currently doesn't appear to respect the `JAVA_ARGS` environment variable.

This is documented upstream as the only way to connect to a database through TLS/SSL:

* https://flywaydb.org/documentation/configuration/ssl
* https://flywaydb.org/blog/jvm-properties

I believe the wrapper needs to include any user created `JAVA_ARGS` and spread that into the actual command to control JVM properties.

I tested this by using something like:

```
export JAVA_ARGS="-Djavax.net.ssl.trustStore=~/truststore.jks -Djavax.net.ssl.trustStorePassword=myPassword"
```

And the SSL connection to a postgres database still didn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206201
