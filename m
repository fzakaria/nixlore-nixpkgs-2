From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-appservice-irc: init at 0.25.0
Date: Thu, 04 Mar 2021 13:52:35 +0000
Message-ID: <113988.c790632869@nixpkgs.nixlore.dev>
In-Reply-To: <113988@nixpkgs.nixlore.dev>
References: <113988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113988#issuecomment-790632869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> jsonschema.exceptions.SchemaError: [{'type': 'string', 'enum': ['admin']}] is not valid under any of the given schemas

This looks like an error in their schema validation, not sure. https://github.com/matrix-org/matrix-appservice-irc/blob/9f119e27cf9070ff1a5d9b22da3c0f9d4ca35a36/config.schema.yml#L137-L141

```patch
            permissions:
                type: "object"
                additionalProperties:
-                   - type: "string"
+                     type: "string"
                      enum: ["admin"]
```
