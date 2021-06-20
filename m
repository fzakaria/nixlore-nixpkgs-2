From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: npmPackage.graphql-request
Date: Sun, 20 Jun 2021 04:04:32 +0000
Message-ID: <127523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127523
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
[`graphql-request`](https://github.com/prisma-labs/graphql-request) is a "minimal GraphQL client supporting Node and browsers for scripts or simple apps". More and more services are offering GraphQL in tandem or replacing REST. Escaping characters and variable interpolation for Bash+cURL+JSON+GraphQL can be unintuitive, and I think `node` scripts could be a lot easier.

An example from their docs (including hypothetical shebang and minor modifications)

```javascript
#! /usr/bin/env nix-shell
/*
#! nix-shell -i node -p nodejs npmPackage.graphql-request
*/

const { request, gql } = require("graphql-request")

const query = gql`
  {
    Movie(title: "Inception") {
      releaseDate
      actors {
        name
      }
    }
  }
`

request("https://api.graph.cool/simple/v1/movies", query)
  .then((data) => console.log(data))
```

This could just be ran in scripts which I would find helpful. Currently, it seems the easiest way for me to do this involves actually running `npm install` with a full `package.json` with a single dependency.

**Metadata**

* homepage URL: https://github.com/prisma-labs/graphql-request
* source URL: https://github.com/prisma-labs/graphql-request
* license: MIT
* platforms: Any that are Node-compatible (mostly only supports LTS)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127523
