From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 02 Sep 2021 12:41:13 +0000
Message-ID: <135934.c911635472@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-911635472
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing this a bit and found some sharp edges. So I installed it from the PR, it works in general. But here's what I get:

```bash
> npm init -y
> npm install typescript ts-node @types/node --save-dev
> prisma init
```

- Edit the `.env` to point to a real database.
- Edit `prisma/schema.prisma to hold a simple data model:

```prisma
datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

generator client {
  provider = "prisma-client-js"
}

model A {
  id Int @id @default(autoincrement())
}
```
- `prisma migrate dev` (works)

At this point, I guess using `ts-node` directly from `npm` is not ok. So We can create a simple bit of code:
```typescript
import { PrismaClient } from '@prisma/client'

const prisma = new PrismaClient()

async function main() {
    const a = await prisma.a.findMany();
    console.log(a);
}


main()
  .catch((e) => {
    throw e
  })
  .finally(async () => {
    await prisma.$disconnect()
  })
```
But this will error out:
```
(node:438649) UnhandledPromiseRejectionWarning: Error: Query engine binary for current platform "linux-nixos" could not be found.
This probably happens, because you built Prisma Client on a different platform.
(Prisma Client looked in "/home/pimeys/code/bug-reproductions/something/node_modules/@prisma/client/runtime/query-engine-linux-nixos")

Searched Locations:

  /home/pimeys/code/bug-reproductions/something/node_modules/.prisma/client
  /home/pimeys/code/bug-reproductions/something/node_modules/@prisma/client
  /home/pimeys/code/bug-reproductions/something/node_modules/@prisma/client
  /home/pimeys/code/bug-reproductions/something/node_modules/.prisma/client
  /home/pimeys/code/bug-reproductions/something/prisma
  /tmp/prisma-engines
  /home/pimeys/code/bug-reproductions/something/node_modules/.prisma/client


To solve this problem, add the platform "linux-nixos" to the "binaryTargets" attribute in the "generator" block in the "schema.prisma" file:
generator client {
  provider      = "prisma-client-js"
  binaryTargets = ["native"]
}

Then run "prisma generate" for your changes to take effect.
Read more about deploying Prisma Client: https://pris.ly/d/client-generator
    at BinaryEngine.getPrismaPath (/home/pimeys/code/bug-reproductions/something/node_modules/@prisma/client/runtime/index.js:29584:15)
    at async /home/pimeys/code/bug-reproductions/something/node_modules/@prisma/client/runtime/index.js:29678:30
(Use `node --trace-warnings ...` to show where the warning was created)
(node:438649) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
(node:438649) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
```
Later today after work I'm continuing testing. I think this might work better if `ts-node` comes from nix, not from `node_modules`...
